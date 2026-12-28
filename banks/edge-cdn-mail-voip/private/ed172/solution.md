```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/hook.conf
acl allow_hook dstdomain .hook.internal
http_access allow allow_hook
EOF
```
