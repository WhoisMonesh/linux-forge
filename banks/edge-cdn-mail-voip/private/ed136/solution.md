```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/blob.conf
acl allow_blob dstdomain .blob.internal
http_access allow allow_blob
EOF
```
