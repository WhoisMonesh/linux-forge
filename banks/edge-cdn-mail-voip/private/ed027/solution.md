```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/data.cf
data.corp.internal smtp:[10.40.1.36]:25
EOF
```
