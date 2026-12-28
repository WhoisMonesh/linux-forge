```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/hr.cf
hr.corp.internal smtp:[10.40.1.58]:25
EOF
```
