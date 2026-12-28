```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/flag.conf
dataset=tank/flag
compression=lz4
atime=off
quota=50G
EOF
```
