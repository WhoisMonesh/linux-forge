```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/bus.conf
acl allow_bus dstdomain .bus.internal
http_access allow allow_bus
EOF
```
