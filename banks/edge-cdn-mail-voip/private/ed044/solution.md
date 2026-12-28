```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/gql.cf
gql.corp.internal smtp:[10.40.1.53]:25
EOF
```
