```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/calc.cf
calc.corp.internal smtp:[10.40.1.25]:25
EOF
```
