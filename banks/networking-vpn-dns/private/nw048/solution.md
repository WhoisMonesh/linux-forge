```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.mercury.internal
$TTL 300
@ IN SOA ns1.mercury.internal. admin.mercury.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.48.10
EOF
```
