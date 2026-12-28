# Fix Corrupt Cron Schedule Syntax (fed)

Cron skipped job `fed` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-fed`. Change it to hourly **`0 * * * *`**.
