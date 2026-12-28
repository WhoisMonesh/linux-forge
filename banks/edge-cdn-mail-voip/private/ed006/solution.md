```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/arch.cf
arch.corp.internal smtp:[10.40.1.15]:25
EOF
```
