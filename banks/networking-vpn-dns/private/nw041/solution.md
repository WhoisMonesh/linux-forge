```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.lantern.internal
$TTL 300
@ IN SOA ns1.lantern.internal. admin.lantern.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.41.10
EOF
```
