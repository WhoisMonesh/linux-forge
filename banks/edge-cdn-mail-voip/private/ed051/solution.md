```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/idx.cf
idx.corp.internal smtp:[10.40.1.60]:25
EOF
```
