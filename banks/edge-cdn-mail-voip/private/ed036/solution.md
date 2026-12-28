```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/file.cf
file.corp.internal smtp:[10.40.1.45]:25
EOF
```
