```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.harbor.internal
$TTL 300
@ IN SOA ns1.harbor.internal. admin.harbor.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.33.10
EOF
```
