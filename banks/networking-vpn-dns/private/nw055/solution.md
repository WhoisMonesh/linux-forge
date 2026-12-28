```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.oasis.internal
$TTL 300
@ IN SOA ns1.oasis.internal. admin.oasis.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.55.10
EOF
```
