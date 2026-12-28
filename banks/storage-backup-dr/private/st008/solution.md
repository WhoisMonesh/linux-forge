```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/auto.conf
dataset=tank/auto
compression=lz4
atime=off
quota=50G
EOF
```
