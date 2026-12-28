```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/edge.conf
acl allow_edge dstdomain .edge.internal
http_access allow allow_edge
EOF
```
