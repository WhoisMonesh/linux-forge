```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.horizon.internal
$TTL 300
@ IN SOA ns1.horizon.internal. admin.horizon.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.35.10
EOF
```
