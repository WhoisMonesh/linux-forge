```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/form.cf
form.corp.internal smtp:[10.40.1.49]:25
EOF
```
