# Register Static Host kafka1.internal

DNS/static resolution for **`kafka1.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `kafka1.internal`.
2. Update `kafka1.internal` to resolve to **`10.20.30.116`**.
3. Confirm with `grep kafka1.internal /etc/hosts`.
