```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/log.conf
acl allow_log dstdomain .log.internal
http_access allow allow_log
EOF
```
