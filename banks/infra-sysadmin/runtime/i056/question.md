# Register Static Host sentry.internal

DNS/static resolution for **`sentry.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `sentry.internal`.
2. Update `sentry.internal` to resolve to **`10.20.30.126`**.
3. Confirm with `grep sentry.internal /etc/hosts`.
