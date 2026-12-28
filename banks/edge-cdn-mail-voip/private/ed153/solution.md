```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/dns.conf
acl allow_dns dstdomain .dns.internal
http_access allow allow_dns
EOF
```
