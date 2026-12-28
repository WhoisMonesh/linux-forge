# Strip SUID Bit from `log-grab`

Binary **`/opt/suid-audit/log-grab`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
