```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.fusion.internal
$TTL 300
@ IN SOA ns1.fusion.internal. admin.fusion.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.30.10
EOF
```
