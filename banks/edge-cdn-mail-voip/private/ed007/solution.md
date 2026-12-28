```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/auth.cf
auth.corp.internal smtp:[10.40.1.16]:25
EOF
```
