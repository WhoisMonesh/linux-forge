```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/kiosk.conf
acl allow_kiosk dstdomain .kiosk.internal
http_access allow allow_kiosk
EOF
```
