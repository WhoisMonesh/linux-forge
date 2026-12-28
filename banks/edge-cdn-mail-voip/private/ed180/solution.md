```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/key.conf
acl allow_key dstdomain .key.internal
http_access allow allow_key
EOF
```
