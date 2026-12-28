```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/flow.conf
acl allow_flow dstdomain .flow.internal
http_access allow allow_flow
EOF
```
