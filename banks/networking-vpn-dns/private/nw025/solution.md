```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.falcon.internal
$TTL 300
@ IN SOA ns1.falcon.internal. admin.falcon.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.25.10
EOF
```
