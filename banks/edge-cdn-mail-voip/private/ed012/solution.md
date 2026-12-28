```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/blob.cf
blob.corp.internal smtp:[10.40.1.21]:25
EOF
```
