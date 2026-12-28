```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/core.conf
dataset=tank/core
compression=lz4
atime=off
quota=50G
EOF
```
