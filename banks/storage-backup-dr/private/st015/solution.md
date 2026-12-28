```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cache.conf
dataset=tank/cache
compression=lz4
atime=off
quota=50G
EOF
```
