```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.beta.internal
$TTL 300
@ IN SOA ns1.beta.internal. admin.beta.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.2.10
EOF
```
