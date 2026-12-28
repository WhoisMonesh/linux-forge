```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.cobalt.internal
$TTL 300
@ IN SOA ns1.cobalt.internal. admin.cobalt.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.17.10
EOF
```
