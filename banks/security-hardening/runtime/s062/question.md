# Strip SUID Bit from `mail-wrap`

Binary **`/opt/suid-audit/mail-wrap`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
