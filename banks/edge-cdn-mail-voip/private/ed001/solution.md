```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/acct.cf
acct.corp.internal smtp:[10.40.1.10]:25
EOF
```
