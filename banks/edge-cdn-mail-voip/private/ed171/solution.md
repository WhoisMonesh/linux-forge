```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/ha.conf
acl allow_ha dstdomain .ha.internal
http_access allow allow_ha
EOF
```
