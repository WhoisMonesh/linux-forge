# Strip SUID Bit from `net-probe`

Binary **`/opt/suid-audit/net-probe`** has an unnecessary SUID bit (`4755`). Change its permissions to **`0755`**.
