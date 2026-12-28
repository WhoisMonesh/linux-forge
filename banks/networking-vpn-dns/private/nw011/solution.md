```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.beacon.internal
$TTL 300
@ IN SOA ns1.beacon.internal. admin.beacon.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.11.10
EOF
```
