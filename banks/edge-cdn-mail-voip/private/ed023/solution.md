```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cms.cf
cms.corp.internal smtp:[10.40.1.32]:25
EOF
```
