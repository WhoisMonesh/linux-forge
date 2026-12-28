```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/gw.conf
acl allow_gw dstdomain .gw.internal
http_access allow allow_gw
EOF
```
