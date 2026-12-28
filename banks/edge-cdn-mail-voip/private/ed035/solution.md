```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/fed.cf
fed.corp.internal smtp:[10.40.1.44]:25
EOF
```
