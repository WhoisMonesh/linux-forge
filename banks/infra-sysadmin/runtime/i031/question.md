# Register Static Host auth.internal

DNS/static resolution for **`auth.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `auth.internal`.
2. Update `auth.internal` to resolve to **`10.20.30.101`**.
3. Confirm with `grep auth.internal /etc/hosts`.
