```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/img.cf
img.corp.internal smtp:[10.40.1.61]:25
EOF
```
