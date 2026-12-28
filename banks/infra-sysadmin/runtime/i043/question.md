# Register Static Host harbor.internal

DNS/static resolution for **`harbor.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `harbor.internal`.
2. Update `harbor.internal` to resolve to **`10.20.30.113`**.
3. Confirm with `grep harbor.internal /etc/hosts`.
