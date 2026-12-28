```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.onyx.internal
$TTL 300
@ IN SOA ns1.onyx.internal. admin.onyx.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.56.10
EOF
```
