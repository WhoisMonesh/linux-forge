```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cart.conf
d /run/cart 0750 root root 1d
EOF
```
