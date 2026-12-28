# Strip SUID Bit from `auth-wrap`

Binary **`/opt/suid-audit/auth-wrap`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
