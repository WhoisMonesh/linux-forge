```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.bridge.internal
$TTL 300
@ IN SOA ns1.bridge.internal. admin.bridge.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.12.10
EOF
```
