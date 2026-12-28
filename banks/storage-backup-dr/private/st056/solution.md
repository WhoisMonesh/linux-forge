```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/key.conf
dataset=tank/key
compression=lz4
atime=off
quota=50G
EOF
```
