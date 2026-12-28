```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cron.conf
acl allow_cron dstdomain .cron.internal
http_access allow allow_cron
EOF
```
