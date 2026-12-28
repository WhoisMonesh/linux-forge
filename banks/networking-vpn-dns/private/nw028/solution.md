```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.forge.internal
$TTL 300
@ IN SOA ns1.forge.internal. admin.forge.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.28.10
EOF
```
