# Strip SUID Bit from `sync-wrap`

Binary **`/opt/suid-audit/sync-wrap`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
