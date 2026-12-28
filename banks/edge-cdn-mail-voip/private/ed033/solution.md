```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/evt.cf
evt.corp.internal smtp:[10.40.1.42]:25
EOF
```
