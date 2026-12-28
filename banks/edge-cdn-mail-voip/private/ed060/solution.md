```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/map.cf
map.corp.internal smtp:[10.40.1.69]:25
EOF
```
