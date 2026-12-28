```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/db.cf
db.corp.internal smtp:[10.40.1.37]:25
EOF
```
