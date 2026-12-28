# Register Static Host kong.internal

DNS/static resolution for **`kong.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `kong.internal`.
2. Update `kong.internal` to resolve to **`10.20.30.128`**.
3. Confirm with `grep kong.internal /etc/hosts`.
