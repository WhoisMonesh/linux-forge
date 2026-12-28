```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cms.conf
acl allow_cms dstdomain .cms.internal
http_access allow allow_cms
EOF
```
