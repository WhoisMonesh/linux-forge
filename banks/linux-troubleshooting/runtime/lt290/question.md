# Fix Corrupt Cron Schedule Syntax (geo)

Host audit / runtime health check flagged an incident related to **`/etc/cron.d/fix-geo`**.

**Tasks:**
1. Inspect `/etc/cron.d/fix-geo` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`0 * * * *`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /etc/cron.d/fix-geo`.
