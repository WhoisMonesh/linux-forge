```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/auto.conf
acl allow_auto dstdomain .auto.internal
http_access allow allow_auto
EOF
```
