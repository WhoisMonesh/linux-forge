```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/fed.conf
acl allow_fed dstdomain .fed.internal
http_access allow allow_fed
EOF
```
