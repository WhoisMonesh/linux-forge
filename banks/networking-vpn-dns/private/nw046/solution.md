```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.matrix.internal
$TTL 300
@ IN SOA ns1.matrix.internal. admin.matrix.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.46.10
EOF
```
