```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.zeta.internal
$TTL 300
@ IN SOA ns1.zeta.internal. admin.zeta.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.6.10
EOF
```
