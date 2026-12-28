```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/data.conf
dataset=tank/data
compression=lz4
atime=off
quota=50G
EOF
```
