# Strip SUID Bit from `legacy-ping`

Binary **`/opt/suid-audit/legacy-ping`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
