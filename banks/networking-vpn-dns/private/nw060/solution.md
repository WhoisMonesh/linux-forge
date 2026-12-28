```bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.peak.internal
$TTL 300
@ IN SOA ns1.peak.internal. admin.peak.internal. (2026122801 3600 600 86400 300)
@ IN A 10.50.60.10
EOF
```
