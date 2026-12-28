# Register Static Host pg-replica.internal

DNS/static resolution for **`pg-replica.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `pg-replica.internal`.
2. Update `pg-replica.internal` to resolve to **`10.20.30.120`**.
3. Confirm with `grep pg-replica.internal /etc/hosts`.
