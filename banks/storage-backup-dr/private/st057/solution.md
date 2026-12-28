```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/kiosk.conf
dataset=tank/kiosk
compression=lz4
atime=off
quota=50G
EOF
```
