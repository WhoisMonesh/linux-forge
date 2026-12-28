```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/fw.conf
acl allow_fw dstdomain .fw.internal
http_access allow allow_fw
EOF
```
