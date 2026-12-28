```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/chat.cf
chat.corp.internal smtp:[10.40.1.29]:25
EOF
```
