# Strip SUID Bit from `cron-wrap`

Binary **`/opt/suid-audit/cron-wrap`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
