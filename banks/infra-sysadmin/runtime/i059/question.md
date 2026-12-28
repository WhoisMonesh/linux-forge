# Register Static Host traefik.internal

DNS/static resolution for **`traefik.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `traefik.internal`.
2. Update `traefik.internal` to resolve to **`10.20.30.129`**.
3. Confirm with `grep traefik.internal /etc/hosts`.
