```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/geo.conf
acl allow_geo dstdomain .geo.internal
http_access allow allow_geo
EOF
```
