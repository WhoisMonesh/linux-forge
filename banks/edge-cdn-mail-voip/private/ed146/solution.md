```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cli.conf
acl allow_cli dstdomain .cli.internal
http_access allow allow_cli
EOF
```
