```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/bill.cf
bill.corp.internal smtp:[10.40.1.20]:25
EOF
```
