```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/chat.conf
acl allow_chat dstdomain .chat.internal
http_access allow allow_chat
EOF
```
