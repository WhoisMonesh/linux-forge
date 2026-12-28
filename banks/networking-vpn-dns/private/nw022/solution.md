```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.echo.internal
$TTL 300
@ IN SOA ns1.echo.internal. admin.echo.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.22.10
EOF
```
