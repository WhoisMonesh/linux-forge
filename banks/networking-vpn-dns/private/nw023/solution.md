```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.edge.internal
$TTL 300
@ IN SOA ns1.edge.internal. admin.edge.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.23.10
EOF
```
