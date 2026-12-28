```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/inv.conf
acl allow_inv dstdomain .inv.internal
http_access allow allow_inv
EOF
```
