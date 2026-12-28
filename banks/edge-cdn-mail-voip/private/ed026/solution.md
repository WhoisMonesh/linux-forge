```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cron.cf
cron.corp.internal smtp:[10.40.1.35]:25
EOF
```
