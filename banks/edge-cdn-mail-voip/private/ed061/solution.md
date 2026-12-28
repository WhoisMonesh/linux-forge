```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/mesh.cf
mesh.corp.internal smtp:[10.40.1.70]:25
EOF
```
