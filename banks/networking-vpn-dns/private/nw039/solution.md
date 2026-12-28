```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.kernel.internal
$TTL 300
@ IN SOA ns1.kernel.internal. admin.kernel.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.39.10
EOF
```
