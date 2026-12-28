```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.jet.internal
$TTL 300
@ IN SOA ns1.jet.internal. admin.jet.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.38.10
EOF
```
