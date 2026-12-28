# Register Static Host nexus.internal

DNS/static resolution for **`nexus.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `nexus.internal`.
2. Update `nexus.internal` to resolve to **`10.20.30.114`**.
3. Confirm with `grep nexus.internal /etc/hosts`.
