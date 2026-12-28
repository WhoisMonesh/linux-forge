```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.origin.internal
$TTL 300
@ IN SOA ns1.origin.internal. admin.origin.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.58.10
EOF
```
