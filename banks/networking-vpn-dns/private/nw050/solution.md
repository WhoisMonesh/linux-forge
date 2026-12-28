```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.meteor.internal
$TTL 300
@ IN SOA ns1.meteor.internal. admin.meteor.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.50.10
EOF
```
