```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/ing.conf
acl allow_ing dstdomain .ing.internal
http_access allow allow_ing
EOF
```
