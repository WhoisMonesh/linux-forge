# Fix Corrupt Cron Schedule Syntax (bus)

Cron skipped job `bus` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-bus`. Change it to hourly **`0 * * * *`**.
