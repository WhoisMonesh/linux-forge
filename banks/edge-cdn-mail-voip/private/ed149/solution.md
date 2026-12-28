```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/crm.conf
acl allow_crm dstdomain .crm.internal
http_access allow allow_crm
EOF
```
