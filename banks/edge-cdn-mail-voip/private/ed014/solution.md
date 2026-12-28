```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/bus.cf
bus.corp.internal smtp:[10.40.1.23]:25
EOF
```
