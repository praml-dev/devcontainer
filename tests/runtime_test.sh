#!/usr/bin/env bash
# Exercises trusted stubs only; never uses Docker on the host.
set -euo pipefail

root=$(CDPATH='' cd -- "${BASH_SOURCE[0]%/*}/.." && pwd -P)
# shellcheck source=lib/runtimes/runtime.sh
source "$root/lib/runtimes/runtime.sh"

tmp=$(mktemp -d)
# The test restricts PATH after saving the path to its cleanup tool.
rm_bin=$(type -P rm)
trap '"$rm_bin" -rf -- "$tmp"' EXIT
export PATH="$root/tests/fixtures"
export TEST_TRACE="$tmp/trace" TEST_REGISTERED="" TEST_DOCKER_STATUS=0

capabilities=(systemd nested_docker unprivileged_outer isolated_namespaces controlled_mounts descendant_limits)
test_blocked=
test_probe_status=1
count=0

trusted_probe() {
    local candidate=$1 runtime=$2 capability=$3
    printf '%s %s %s\n' "$candidate" "$runtime" "$capability" >> "$TEST_TRACE"
    # Noise must not become a launch flag even when the probe succeeds.
    printf '%s\n' '--runtime=runc'
    if [ "$capability" = "$test_blocked" ]; then
        return "$test_probe_status"
    fi
    return 0
}

fail_test() {
    printf 'not ok - %s: %s\n' "$label" "$1" >&2
    printf 'status=%q stdout=%q stderr=%q trace=%q\n' "$status" "$out" "$err" "$trace" >&2
    exit 1
}

check() {
    local label=$1 expected_status=$2 expected_out=$3 expected_err=$4 expected_trace=$5
    shift 5
    local status=0 out err trace
    : > "$TEST_TRACE"
    devc_runtime_require "$@" > "$tmp/stdout" 2> "$tmp/stderr" || status=$?
    out=$(<"$tmp/stdout")
    err=$(<"$tmp/stderr")
    trace=$(<"$TEST_TRACE")
    [ "$status" -eq "$expected_status" ] || fail_test 'wrong status'
    [ "$out" = "$expected_out" ] || fail_test 'wrong stdout'
    if [ -n "$expected_err" ]; then
        [[ $err == *"$expected_err"* ]] || fail_test 'missing diagnostic'
    else
        [ -z "$err" ] || fail_test 'unexpected diagnostic'
    fi
    [ "$trace" = "$expected_trace" ] || fail_test 'wrong Docker/probe calls'
    count=$((count + 1))
    printf 'ok %d - %s\n' "$count" "$label"
}

TEST_REGISTERED=$'runc\nrunsc\nsysbox-runc\n'
check 'no implicit default' 2 '' 'expected a candidate' ''
check 'missing probe argument' 2 '' 'expected a candidate' '' sysbox
check 'extra arguments rejected' 2 '' 'expected a candidate' '' sysbox trusted_probe extra
for invalid in '' runc runsc SYSBOX unknown '*'; do
    check "reject candidate [$invalid]" 2 '' 'unknown candidate' '' "$invalid" trusted_probe
done
check 'probe function must exist' 1 '' 'no trusted capability probe' '' sysbox unavailable_probe
check 'empty probe rejected' 1 '' 'no trusted capability probe' '' gvisor ''
check 'a builtin is not a trusted probe function' 1 '' 'no trusted capability probe' '' gvisor printf

for candidate in sysbox gvisor; do
    if [ "$candidate" = sysbox ]; then
        engine_runtime=sysbox-runc
    else
        engine_runtime=runsc
    fi
    expected_trace=info
    for capability in "${capabilities[@]}"; do
        expected_trace+=$'\n'"$candidate $engine_runtime $capability"
        test_blocked=$capability
        check "$candidate rejects missing $capability" 1 '' "missing mandatory capability $capability" \
            "$expected_trace" "$candidate" trusted_probe
    done
    test_blocked=
    check "$candidate accepted with every capability" 0 "--runtime=$engine_runtime" '' \
        "$expected_trace" "$candidate" trusted_probe
done

TEST_REGISTERED=$'runsc\nrunc\nsysbox-runc-other\n'
check 'Sysbox absent; no gVisor or runc fallback' 1 '' 'sysbox-runc is not registered' info sysbox trusted_probe
TEST_REGISTERED=$'sysbox-runc\nrunc\ncustom-runsc\nRUNSC\n'
check 'gVisor absent; no Sysbox or runc fallback' 1 '' 'runsc is not registered' info gvisor trusted_probe
TEST_REGISTERED=''
check 'empty registry rejected' 1 '' 'runsc is not registered' info gvisor trusted_probe

TEST_REGISTERED=$'sysbox-runc\n'
TEST_DOCKER_STATUS=9
check 'failed Docker query rejected despite matching output' 1 '' 'could not query Docker' info sysbox trusted_probe
TEST_DOCKER_STATUS=0

test_blocked=systemd
test_probe_status=7
check 'unexpected probe failure rejected' 1 '' 'probe failed for systemd (status 7)' \
    $'info\nsysbox sysbox-runc systemd' sysbox trusted_probe

PATH=$tmp
check 'Docker CLI absent' 1 '' 'could not query Docker' '' gvisor trusted_probe
printf '1..%d\n' "$count"
