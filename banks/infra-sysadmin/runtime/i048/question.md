# Register Static Host kafka3.internal

DNS/static resolution for **`kafka3.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `kafka3.internal`.
2. Update `kafka3.internal` to resolve to **`10.20.30.118`**.
3. Confirm with `grep kafka3.internal /etc/hosts`.
