```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/alert.cf
alert.corp.internal smtp:[10.40.1.12]:25
EOF
```
