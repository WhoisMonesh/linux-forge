```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cache.conf
acl allow_cache dstdomain .cache.internal
http_access allow allow_cache
EOF
```
