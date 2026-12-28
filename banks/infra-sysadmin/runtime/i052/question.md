# Register Static Host redis2.internal

DNS/static resolution for **`redis2.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `redis2.internal`.
2. Update `redis2.internal` to resolve to **`10.20.30.122`**.
3. Confirm with `grep redis2.internal /etc/hosts`.
