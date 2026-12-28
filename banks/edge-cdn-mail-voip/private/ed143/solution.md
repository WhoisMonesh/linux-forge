```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cert.conf
acl allow_cert dstdomain .cert.internal
http_access allow allow_cert
EOF
```
