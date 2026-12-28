# Register Static Host grafana.internal

DNS/static resolution for **`grafana.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `grafana.internal`.
2. Update `grafana.internal` to resolve to **`10.20.30.106`**.
3. Confirm with `grep grafana.internal /etc/hosts`.
