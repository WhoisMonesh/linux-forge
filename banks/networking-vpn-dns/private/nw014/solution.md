```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.cedar.internal
$TTL 300
@ IN SOA ns1.cedar.internal. admin.cedar.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.14.10
EOF
```
