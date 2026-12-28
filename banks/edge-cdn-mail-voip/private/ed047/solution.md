```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/ha.cf
ha.corp.internal smtp:[10.40.1.56]:25
EOF
```
