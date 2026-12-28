```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/exp.cf
exp.corp.internal smtp:[10.40.1.43]:25
EOF
```
