```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.crown.internal
$TTL 300
@ IN SOA ns1.crown.internal. admin.crown.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.20.10
EOF
```
