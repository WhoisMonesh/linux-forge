```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/flag.cf
flag.corp.internal smtp:[10.40.1.47]:25
EOF
```
