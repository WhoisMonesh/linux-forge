# Fix Corrupt Cron Schedule Syntax (kiosk)

Cron skipped job `kiosk` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-kiosk`. Change it to hourly **`0 * * * *`**.
