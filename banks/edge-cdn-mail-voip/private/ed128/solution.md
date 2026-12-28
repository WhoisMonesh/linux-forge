```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/api.conf
acl allow_api dstdomain .api.internal
http_access allow allow_api
EOF
```
