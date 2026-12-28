```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/evt.conf
acl allow_evt dstdomain .evt.internal
http_access allow allow_evt
EOF
```
