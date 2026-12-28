```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/meta.cf
meta.corp.internal smtp:[10.40.1.71]:25
EOF
```
