```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/ci.cf
ci.corp.internal smtp:[10.40.1.30]:25
EOF
```
