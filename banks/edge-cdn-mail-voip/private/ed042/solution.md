```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/geo.cf
geo.corp.internal smtp:[10.40.1.51]:25
EOF
```
