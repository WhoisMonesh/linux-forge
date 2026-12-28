```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.mesh.internal
$TTL 300
@ IN SOA ns1.mesh.internal. admin.mesh.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.49.10
EOF
```
