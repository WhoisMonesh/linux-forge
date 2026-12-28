```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/fw.conf
dataset=tank/fw
compression=lz4
atime=off
quota=50G
EOF
```
