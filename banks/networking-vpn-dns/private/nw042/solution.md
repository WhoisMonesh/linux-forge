```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.lattice.internal
$TTL 300
@ IN SOA ns1.lattice.internal. admin.lattice.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.42.10
EOF
```
