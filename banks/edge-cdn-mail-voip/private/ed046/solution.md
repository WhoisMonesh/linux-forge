```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/gw.cf
gw.corp.internal smtp:[10.40.1.55]:25
EOF
```
