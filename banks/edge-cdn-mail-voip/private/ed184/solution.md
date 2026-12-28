```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/map.conf
acl allow_map dstdomain .map.internal
http_access allow allow_map
EOF
```
