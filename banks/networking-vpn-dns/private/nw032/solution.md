```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.granite.internal
$TTL 300
@ IN SOA ns1.granite.internal. admin.granite.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.32.10
EOF
```
