# Register Static Host nomad.internal

DNS/static resolution for **`nomad.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `nomad.internal`.
2. Update `nomad.internal` to resolve to **`10.20.30.104`**.
3. Confirm with `grep nomad.internal /etc/hosts`.
