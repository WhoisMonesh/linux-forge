```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.fiber.internal
$TTL 300
@ IN SOA ns1.fiber.internal. admin.fiber.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.26.10
EOF
```
