```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/kiosk.cf
kiosk.corp.internal smtp:[10.40.1.66]:25
EOF
```
