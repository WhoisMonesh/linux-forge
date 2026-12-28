```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.theta.internal
$TTL 300
@ IN SOA ns1.theta.internal. admin.theta.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.7.10
EOF
```
