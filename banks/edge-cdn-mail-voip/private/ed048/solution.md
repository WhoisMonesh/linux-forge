```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/hook.cf
hook.corp.internal smtp:[10.40.1.57]:25
EOF
```
