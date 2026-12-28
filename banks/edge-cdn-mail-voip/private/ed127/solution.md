```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/alert.conf
acl allow_alert dstdomain .alert.internal
http_access allow allow_alert
EOF
```
