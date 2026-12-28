```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/bak.conf
dataset=tank/bak
compression=lz4
atime=off
quota=50G
EOF
```
