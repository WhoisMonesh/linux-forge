# Fix Corrupt Cron Schedule Syntax (etl)

Cron skipped job `etl` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-etl`. Change it to hourly **`0 * * * *`**.
