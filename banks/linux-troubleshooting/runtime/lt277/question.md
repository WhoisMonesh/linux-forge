# Fix Corrupt Cron Schedule Syntax (dns)

Cron skipped job `dns` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-dns`. Change it to hourly **`0 * * * *`**.
