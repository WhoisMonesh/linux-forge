```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/adm.cf
adm.corp.internal smtp:[10.40.1.11]:25
EOF
```
