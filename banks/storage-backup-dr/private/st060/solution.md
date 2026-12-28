```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/map.conf
dataset=tank/map
compression=lz4
atime=off
quota=50G
EOF
```
