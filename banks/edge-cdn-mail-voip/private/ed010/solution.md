```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/batch.cf
batch.corp.internal smtp:[10.40.1.19]:25
EOF
```
