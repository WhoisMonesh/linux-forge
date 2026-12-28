```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/batch.conf
dataset=tank/batch
compression=lz4
atime=off
quota=50G
EOF
```
