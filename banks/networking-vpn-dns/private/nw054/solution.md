```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.nova.internal
$TTL 300
@ IN SOA ns1.nova.internal. admin.nova.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.54.10
EOF
```
