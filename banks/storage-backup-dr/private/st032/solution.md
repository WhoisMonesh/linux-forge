```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/etl.conf
dataset=tank/etl
compression=lz4
atime=off
quota=50G
EOF
```
