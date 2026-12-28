```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.drift.internal
$TTL 300
@ IN SOA ns1.drift.internal. admin.drift.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.21.10
EOF
```
