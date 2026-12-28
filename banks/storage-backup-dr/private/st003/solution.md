```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/alert.conf
dataset=tank/alert
compression=lz4
atime=off
quota=50G
EOF
```
