# Strip SUID Bit from `key-wrap`

Binary **`/opt/suid-audit/key-wrap`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
