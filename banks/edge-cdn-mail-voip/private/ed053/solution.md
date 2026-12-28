```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/ing.cf
ing.corp.internal smtp:[10.40.1.62]:25
EOF
```
