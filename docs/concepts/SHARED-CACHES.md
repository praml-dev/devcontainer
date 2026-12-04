# Shared caches

Deferred. Writable Maven repository only, not settings or credentials; optional shared Git data. Cross-build poisoning accepted for untrusted builds only. Never use these caches for trusted releases. No host Git execution or hooks from untrusted data. Separate inner Docker storage per sandbox; optional registry mirror.
