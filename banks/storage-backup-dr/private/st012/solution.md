```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/blob.conf
dataset=tank/blob
compression=lz4
atime=off
quota=50G
EOF
```
