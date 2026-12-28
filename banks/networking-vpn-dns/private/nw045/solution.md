```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.lunar.internal
$TTL 300
@ IN SOA ns1.lunar.internal. admin.lunar.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.45.10
EOF
```
