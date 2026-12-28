```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/app.conf
acl allow_app dstdomain .app.internal
http_access allow allow_app
EOF
```
