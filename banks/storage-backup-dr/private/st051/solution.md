```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/idx.conf
dataset=tank/idx
compression=lz4
atime=off
quota=50G
EOF
```
