```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.epsilon.internal
$TTL 300
@ IN SOA ns1.epsilon.internal. admin.epsilon.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.5.10
EOF
```
