# Register Static Host vault.internal

DNS/static resolution for **`vault.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `vault.internal`.
2. Update `vault.internal` to resolve to **`10.20.30.102`**.
3. Confirm with `grep vault.internal /etc/hosts`.
