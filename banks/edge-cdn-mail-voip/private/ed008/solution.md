```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/auto.cf
auto.corp.internal smtp:[10.40.1.17]:25
EOF
```
