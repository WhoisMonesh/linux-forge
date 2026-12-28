```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/auth.conf
acl allow_auth dstdomain .auth.internal
http_access allow allow_auth
EOF
```
