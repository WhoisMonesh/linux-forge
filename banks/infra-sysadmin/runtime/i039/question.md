# Register Static Host jaeger.internal

DNS/static resolution for **`jaeger.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `jaeger.internal`.
2. Update `jaeger.internal` to resolve to **`10.20.30.109`**.
3. Confirm with `grep jaeger.internal /etc/hosts`.
