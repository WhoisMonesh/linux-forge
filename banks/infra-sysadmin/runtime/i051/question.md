# Register Static Host redis1.internal

DNS/static resolution for **`redis1.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `redis1.internal`.
2. Update `redis1.internal` to resolve to **`10.20.30.121`**.
3. Confirm with `grep redis1.internal /etc/hosts`.
