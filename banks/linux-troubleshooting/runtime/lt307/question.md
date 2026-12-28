# Fix Corrupt Cron Schedule Syntax (mail)

Cron skipped job `mail` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-mail`. Change it to hourly **`0 * * * *`**.
