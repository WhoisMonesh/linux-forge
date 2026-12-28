```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/data.conf
acl allow_data dstdomain .data.internal
http_access allow allow_data
EOF
```
