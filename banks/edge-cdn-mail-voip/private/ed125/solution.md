```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/acct.conf
acl allow_acct dstdomain .acct.internal
http_access allow allow_acct
EOF
```
