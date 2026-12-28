```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.iron.internal
$TTL 300
@ IN SOA ns1.iron.internal. admin.iron.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.36.10
EOF
```
