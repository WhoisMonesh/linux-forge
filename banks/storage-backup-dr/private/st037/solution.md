```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/fin.conf
dataset=tank/fin
compression=lz4
atime=off
quota=50G
EOF
```
