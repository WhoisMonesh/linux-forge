```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cart.conf
[cart]
  path = /srv/smb/cart
  read only = no
  valid users = @cart
EOF
```
