# Register Static Host jenkins.internal

DNS/static resolution for **`jenkins.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `jenkins.internal`.
2. Update `jenkins.internal` to resolve to **`10.20.30.111`**.
3. Confirm with `grep jenkins.internal /etc/hosts`.
