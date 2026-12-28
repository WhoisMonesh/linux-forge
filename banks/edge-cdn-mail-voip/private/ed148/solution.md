```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/core.conf
acl allow_core dstdomain .core.internal
http_access allow allow_core
EOF
```
