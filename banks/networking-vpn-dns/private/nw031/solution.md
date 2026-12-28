```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.glide.internal
$TTL 300
@ IN SOA ns1.glide.internal. admin.glide.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.31.10
EOF
```
