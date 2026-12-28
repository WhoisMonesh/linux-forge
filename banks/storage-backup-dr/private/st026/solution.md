```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cron.conf
dataset=tank/cron
compression=lz4
atime=off
quota=50G
EOF
```
