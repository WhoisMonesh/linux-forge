# Register Static Host tempo.internal

DNS/static resolution for **`tempo.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `tempo.internal`.
2. Update `tempo.internal` to resolve to **`10.20.30.108`**.
3. Confirm with `grep tempo.internal /etc/hosts`.
