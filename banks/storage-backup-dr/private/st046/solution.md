```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/gw.conf
dataset=tank/gw
compression=lz4
atime=off
quota=50G
EOF
```
