```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/db.conf
dataset=tank/db
compression=lz4
atime=off
quota=50G
EOF
```
