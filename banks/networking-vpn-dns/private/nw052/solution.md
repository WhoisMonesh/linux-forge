```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.nimbus.internal
$TTL 300
@ IN SOA ns1.nimbus.internal. admin.nimbus.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.52.10
EOF
```
