```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.oxide.internal
$TTL 300
@ IN SOA ns1.oxide.internal. admin.oxide.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.59.10
EOF
```
