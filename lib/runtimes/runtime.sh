#!/usr/bin/env bash

# Trusted host-side preflight only. No workload launch or host policy here.
# See docs/RUNTIMES.md for the capability-probe contract.
devc_runtime_require() {
    if [ "$#" -ne 2 ]; then
        printf 'devc runtime: expected a candidate and a trusted capability-probe function\n' >&2
        return 2
    fi

    local candidate="$1" probe="$2" engine_runtime
    if [ "$candidate" = sysbox ]; then
        engine_runtime=sysbox-runc
    elif [ "$candidate" = gvisor ]; then
        engine_runtime=runsc
    else
        printf 'devc runtime: unknown candidate %q (expected sysbox or gvisor)\n' "$candidate" >&2
        return 2
    fi

    if ! declare -F -- "$probe" >/dev/null; then
        printf 'devc runtime: no trusted capability probe for %s\n' "$candidate" >&2
        return 1
    fi

    # Check registered keys, not substrings or the engine default. All Docker
    # access uses the caller's trusted context and is read-only.
    local registered name found=0
    if ! registered=$(command docker info --format '{{range $name, $value := .Runtimes}}{{println $name}}{{end}}'); then
        printf 'devc runtime: could not query Docker runtime registrations for %s\n' "$candidate" >&2
        return 1
    fi
    while IFS= read -r name; do
        if [ "$name" = "$engine_runtime" ]; then
            found=1
            break
        fi
    done <<< "$registered"
    if [ "$found" -ne 1 ]; then
        printf 'devc runtime: %s is not registered in Docker (candidate %s)\n' "$engine_runtime" "$candidate" >&2
        return 1
    fi

    local capability probe_status
    for capability in systemd nested_docker unprivileged_outer isolated_namespaces controlled_mounts descendant_limits; do
        # A probe must report via its status, not stdout, and cannot change
        # the caller's shell state or replace the selected runtime.
        if ( "$probe" "$candidate" "$engine_runtime" "$capability" ) >/dev/null; then
            continue
        else
            probe_status=$?
        fi
        if [ "$probe_status" -eq 1 ]; then
            printf 'devc runtime: %s missing mandatory capability %s\n' "$candidate" "$capability" >&2
        else
            printf 'devc runtime: %s probe failed for %s (status %d)\n' "$candidate" "$capability" "$probe_status" >&2
        fi
        return 1
    done

    printf -- '--runtime=%s\n' "$engine_runtime"
}
