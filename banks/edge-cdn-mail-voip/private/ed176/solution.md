```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/img.conf
acl allow_img dstdomain .img.internal
http_access allow allow_img
EOF
```
