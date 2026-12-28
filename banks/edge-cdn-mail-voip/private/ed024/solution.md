```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/core.cf
core.corp.internal smtp:[10.40.1.33]:25
EOF
```
