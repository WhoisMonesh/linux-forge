# Register Static Host sonar.internal

DNS/static resolution for **`sonar.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `sonar.internal`.
2. Update `sonar.internal` to resolve to **`10.20.30.115`**.
3. Confirm with `grep sonar.internal /etc/hosts`.
