```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/boot.cf
boot.corp.internal smtp:[10.40.1.22]:25
EOF
```
