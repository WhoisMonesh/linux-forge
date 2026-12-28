```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.nexus.internal
$TTL 300
@ IN SOA ns1.nexus.internal. admin.nexus.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.51.10
EOF
```
