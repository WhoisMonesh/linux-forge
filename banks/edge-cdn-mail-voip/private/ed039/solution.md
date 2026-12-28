```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/flow.cf
flow.corp.internal smtp:[10.40.1.48]:25
EOF
```
