```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/calc.conf
acl allow_calc dstdomain .calc.internal
http_access allow allow_calc
EOF
```
