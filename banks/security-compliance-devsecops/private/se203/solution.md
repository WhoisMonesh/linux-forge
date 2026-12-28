```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cart
# AppArmor profile for cart
/usr/local/bin/cart rix,
/var/log/cart.log rw,
EOF
```
