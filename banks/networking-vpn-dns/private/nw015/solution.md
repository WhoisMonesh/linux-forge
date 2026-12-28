```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.cipher.internal
$TTL 300
@ IN SOA ns1.cipher.internal. admin.cipher.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.15.10
EOF
```
