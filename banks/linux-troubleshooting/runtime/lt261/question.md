# Fix Corrupt Cron Schedule Syntax (boot)

Cron skipped job `boot` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-boot`. Change it to hourly **`0 * * * *`**.
