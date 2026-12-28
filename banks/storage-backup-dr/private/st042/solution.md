```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/geo.conf
dataset=tank/geo
compression=lz4
atime=off
quota=50G
EOF
```
