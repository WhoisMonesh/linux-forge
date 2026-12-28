```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/adm.conf
acl allow_adm dstdomain .adm.internal
http_access allow allow_adm
EOF
```
