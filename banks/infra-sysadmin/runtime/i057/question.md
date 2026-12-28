# Register Static Host keycloak.internal

DNS/static resolution for **`keycloak.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `keycloak.internal`.
2. Update `keycloak.internal` to resolve to **`10.20.30.127`**.
3. Confirm with `grep keycloak.internal /etc/hosts`.
