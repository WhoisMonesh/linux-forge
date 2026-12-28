```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cli.cf
cli.corp.internal smtp:[10.40.1.31]:25
EOF
```
