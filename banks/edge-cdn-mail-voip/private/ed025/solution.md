```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/crm.cf
crm.corp.internal smtp:[10.40.1.34]:25
EOF
```
