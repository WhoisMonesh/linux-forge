```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/meta.conf
dataset=tank/meta
compression=lz4
atime=off
quota=50G
EOF
```
