# Fix Corrupt Cron Schedule Syntax (db)

Cron skipped job `db` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-db`. Change it to hourly **`0 * * * *`**.
