# Register Static Host pg-primary.internal

DNS/static resolution for **`pg-primary.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `pg-primary.internal`.
2. Update `pg-primary.internal` to resolve to **`10.20.30.119`**.
3. Confirm with `grep pg-primary.internal /etc/hosts`.
