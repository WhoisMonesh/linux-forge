```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/exp.conf
acl allow_exp dstdomain .exp.internal
http_access allow allow_exp
EOF
```
