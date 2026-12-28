```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/iam.cf
iam.corp.internal smtp:[10.40.1.59]:25
EOF
```
