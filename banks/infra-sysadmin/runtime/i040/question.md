# Register Static Host gitlab.internal

DNS/static resolution for **`gitlab.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `gitlab.internal`.
2. Update `gitlab.internal` to resolve to **`10.20.30.110`**.
3. Confirm with `grep gitlab.internal /etc/hosts`.
