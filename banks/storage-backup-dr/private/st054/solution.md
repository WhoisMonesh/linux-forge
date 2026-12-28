```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/inv.conf
dataset=tank/inv
compression=lz4
atime=off
quota=50G
EOF
```
