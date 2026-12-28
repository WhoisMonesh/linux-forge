```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cert.cf
cert.corp.internal smtp:[10.40.1.28]:25
EOF
```
