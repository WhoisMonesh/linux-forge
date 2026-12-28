```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/fw.cf
fw.corp.internal smtp:[10.40.1.50]:25
EOF
```
