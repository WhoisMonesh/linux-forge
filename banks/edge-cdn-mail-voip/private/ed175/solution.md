```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/idx.conf
acl allow_idx dstdomain .idx.internal
http_access allow allow_idx
EOF
```
