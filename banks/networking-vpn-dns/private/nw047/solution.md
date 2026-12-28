```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.meadow.internal
$TTL 300
@ IN SOA ns1.meadow.internal. admin.meadow.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.47.10
EOF
```
