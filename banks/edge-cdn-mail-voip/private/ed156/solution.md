```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/etl.conf
acl allow_etl dstdomain .etl.internal
http_access allow allow_etl
EOF
```
