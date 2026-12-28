```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.kite.internal
$TTL 300
@ IN SOA ns1.kite.internal. admin.kite.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.40.10
EOF
```
