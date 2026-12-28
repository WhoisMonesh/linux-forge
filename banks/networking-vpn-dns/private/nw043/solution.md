```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.legacy.internal
$TTL 300
@ IN SOA ns1.legacy.internal. admin.legacy.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.43.10
EOF
```
