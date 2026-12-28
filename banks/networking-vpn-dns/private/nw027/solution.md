```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.flare.internal
$TTL 300
@ IN SOA ns1.flare.internal. admin.flare.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.27.10
EOF
```
