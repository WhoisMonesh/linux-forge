```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cart.conf
[realms]
  CART.INTERNAL = {
    kdc = kdc.cart.internal
  }
EOF
```
