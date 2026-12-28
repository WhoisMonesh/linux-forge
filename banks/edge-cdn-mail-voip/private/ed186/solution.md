```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/meta.conf
acl allow_meta dstdomain .meta.internal
http_access allow allow_meta
EOF
```
