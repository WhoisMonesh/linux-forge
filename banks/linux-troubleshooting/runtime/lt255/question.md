# Fix Corrupt Cron Schedule Syntax (auth)

Cron skipped job `auth` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-auth`. Change it to hourly **`0 * * * *`**.
