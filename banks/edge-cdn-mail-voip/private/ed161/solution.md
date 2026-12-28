```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/fin.conf
acl allow_fin dstdomain .fin.internal
http_access allow allow_fin
EOF
```
