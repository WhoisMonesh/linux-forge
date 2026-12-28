```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/flag.conf
acl allow_flag dstdomain .flag.internal
http_access allow allow_flag
EOF
```
