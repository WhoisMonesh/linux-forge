```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cdn.cf
cdn.corp.internal smtp:[10.40.1.27]:25
EOF
```
