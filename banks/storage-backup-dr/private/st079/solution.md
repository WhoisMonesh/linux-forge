```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cart.conf
ARRAY /dev/md/cart metadata=1.2 level=raid1 num-devices=2
EOF
```
