```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/boot.conf
acl allow_boot dstdomain .boot.internal
http_access allow allow_boot
EOF
```
