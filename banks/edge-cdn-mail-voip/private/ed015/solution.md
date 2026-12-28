```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cache.cf
cache.corp.internal smtp:[10.40.1.24]:25
EOF
```
