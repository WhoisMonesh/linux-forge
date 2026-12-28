```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/ci.conf
acl allow_ci dstdomain .ci.internal
http_access allow allow_ci
EOF
```
