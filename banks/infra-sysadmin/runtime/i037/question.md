# Register Static Host loki.internal

DNS/static resolution for **`loki.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `loki.internal`.
2. Update `loki.internal` to resolve to **`10.20.30.107`**.
3. Confirm with `grep loki.internal /etc/hosts`.
