```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/bus.conf
dataset=tank/bus
compression=lz4
atime=off
quota=50G
EOF
```
