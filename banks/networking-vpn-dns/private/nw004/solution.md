```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.delta.internal
$TTL 300
@ IN SOA ns1.delta.internal. admin.delta.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.4.10
EOF
```
