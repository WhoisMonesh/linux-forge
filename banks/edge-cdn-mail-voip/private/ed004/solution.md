```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/api.cf
api.corp.internal smtp:[10.40.1.13]:25
EOF
```
