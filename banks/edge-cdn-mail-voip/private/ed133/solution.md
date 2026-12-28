```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/bak.conf
acl allow_bak dstdomain .bak.internal
http_access allow allow_bak
EOF
```
