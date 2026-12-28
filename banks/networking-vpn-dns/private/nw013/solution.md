```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.carbon.internal
$TTL 300
@ IN SOA ns1.carbon.internal. admin.carbon.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.13.10
EOF
```
