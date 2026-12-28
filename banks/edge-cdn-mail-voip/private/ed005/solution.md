```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/app.cf
app.corp.internal smtp:[10.40.1.14]:25
EOF
```
