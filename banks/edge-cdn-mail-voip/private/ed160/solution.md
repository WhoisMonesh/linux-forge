```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/file.conf
acl allow_file dstdomain .file.internal
http_access allow allow_file
EOF
```
