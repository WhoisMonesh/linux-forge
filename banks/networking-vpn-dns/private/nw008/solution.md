```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.omega.internal
$TTL 300
@ IN SOA ns1.omega.internal. admin.omega.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.8.10
EOF
```
