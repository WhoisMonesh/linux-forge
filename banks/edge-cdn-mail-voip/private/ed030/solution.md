```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/docs.cf
docs.corp.internal smtp:[10.40.1.39]:25
EOF
```
