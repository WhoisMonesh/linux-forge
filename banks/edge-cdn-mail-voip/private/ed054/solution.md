```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/inv.cf
inv.corp.internal smtp:[10.40.1.63]:25
EOF
```
