```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.frost.internal
$TTL 300
@ IN SOA ns1.frost.internal. admin.frost.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.29.10
EOF
```
