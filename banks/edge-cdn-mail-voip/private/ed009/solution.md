```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/bak.cf
bak.corp.internal smtp:[10.40.1.18]:25
EOF
```
