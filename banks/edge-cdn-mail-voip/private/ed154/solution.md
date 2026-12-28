```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/docs.conf
acl allow_docs dstdomain .docs.internal
http_access allow allow_docs
EOF
```
