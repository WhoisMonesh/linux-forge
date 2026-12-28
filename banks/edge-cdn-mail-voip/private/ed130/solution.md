```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/arch.conf
acl allow_arch dstdomain .arch.internal
http_access allow allow_arch
EOF
```
