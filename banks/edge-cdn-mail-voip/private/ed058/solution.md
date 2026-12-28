```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/log.cf
log.corp.internal smtp:[10.40.1.67]:25
EOF
```
