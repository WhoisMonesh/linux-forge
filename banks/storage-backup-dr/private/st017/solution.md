```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cart.conf
dataset=tank/cart
compression=lz4
atime=off
quota=50G
EOF
```
