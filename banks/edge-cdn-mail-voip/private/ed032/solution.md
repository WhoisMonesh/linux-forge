```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/etl.cf
etl.corp.internal smtp:[10.40.1.41]:25
EOF
```
