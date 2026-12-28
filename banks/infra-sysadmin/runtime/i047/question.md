# Register Static Host kafka2.internal

DNS/static resolution for **`kafka2.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `kafka2.internal`.
2. Update `kafka2.internal` to resolve to **`10.20.30.117`**.
3. Confirm with `grep kafka2.internal /etc/hosts`.
