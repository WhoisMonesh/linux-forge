```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/mail.cf
mail.corp.internal smtp:[10.40.1.68]:25
EOF
```
