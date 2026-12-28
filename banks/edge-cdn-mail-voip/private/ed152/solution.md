```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/db.conf
acl allow_db dstdomain .db.internal
http_access allow allow_db
EOF
```
