# Strip SUID Bit from `debug-dump`

Binary **`/opt/suid-audit/debug-dump`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
