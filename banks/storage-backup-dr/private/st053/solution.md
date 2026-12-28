```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/ing.conf
dataset=tank/ing
compression=lz4
atime=off
quota=50G
EOF
```
