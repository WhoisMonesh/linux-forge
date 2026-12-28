```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/batch.conf
acl allow_batch dstdomain .batch.internal
http_access allow allow_batch
EOF
```
