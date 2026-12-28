```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/key.cf
key.corp.internal smtp:[10.40.1.65]:25
EOF
```
