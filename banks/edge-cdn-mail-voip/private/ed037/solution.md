```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/fin.cf
fin.corp.internal smtp:[10.40.1.46]:25
EOF
```
