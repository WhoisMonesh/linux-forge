```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/edge.cf
edge.corp.internal smtp:[10.40.1.40]:25
EOF
```
