# Fix Corrupt Cron Schedule Syntax (grpc)

Cron skipped job `grpc` due to invalid schedule **`INVALID_CRON`** in `/etc/cron.d/fix-grpc`. Change it to hourly **`0 * * * *`**.
