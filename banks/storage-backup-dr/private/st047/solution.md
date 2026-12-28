```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/ha.conf
dataset=tank/ha
compression=lz4
atime=off
quota=50G
EOF
```
