```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/log.conf
dataset=tank/log
compression=lz4
atime=off
quota=50G
EOF
```
