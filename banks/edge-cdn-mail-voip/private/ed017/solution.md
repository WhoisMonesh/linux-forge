```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cart.cf
cart.corp.internal smtp:[10.40.1.26]:25
EOF
```
