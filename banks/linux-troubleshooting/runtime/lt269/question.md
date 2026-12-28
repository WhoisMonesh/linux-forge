# Fix Corrupt Cron Schedule Syntax (ci)

Cron skipped job `ci` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-ci`. Change it to hourly **`0 * * * *`**.
