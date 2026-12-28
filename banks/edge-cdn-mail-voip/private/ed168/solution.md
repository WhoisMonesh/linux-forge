```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/gql.conf
acl allow_gql dstdomain .gql.internal
http_access allow allow_gql
EOF
```
