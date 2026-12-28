# Register Static Host prom.internal

DNS/static resolution for **`prom.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `prom.internal`.
2. Update `prom.internal` to resolve to **`10.20.30.105`**.
3. Confirm with `grep prom.internal /etc/hosts`.
