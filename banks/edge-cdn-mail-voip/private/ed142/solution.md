```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cdn.conf
acl allow_cdn dstdomain .cdn.internal
http_access allow allow_cdn
EOF
```
