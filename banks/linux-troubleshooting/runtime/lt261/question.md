# Fix Corrupt Cron Schedule Syntax (boot)

Host audit / runtime health check flagged an incident related to **`/etc/cron.d/fix-boot`**.

**Tasks:**
1. Inspect `/etc/cron.d/fix-boot` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`0 * * * *`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /etc/cron.d/fix-boot`.
