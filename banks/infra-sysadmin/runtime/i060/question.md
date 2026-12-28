# Register Static Host bastion.internal

DNS/static resolution for **`bastion.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `bastion.internal`.
2. Update `bastion.internal` to resolve to **`10.20.30.130`**.
3. Confirm with `grep bastion.internal /etc/hosts`.
