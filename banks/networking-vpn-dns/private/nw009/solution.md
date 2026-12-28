```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.apex.internal
$TTL 300
@ IN SOA ns1.apex.internal. admin.apex.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.9.10
EOF
```
