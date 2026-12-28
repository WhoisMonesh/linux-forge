```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.core.internal
$TTL 300
@ IN SOA ns1.core.internal. admin.core.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.19.10
EOF
```
