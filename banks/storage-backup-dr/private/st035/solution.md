```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/fed.conf
dataset=tank/fed
compression=lz4
atime=off
quota=50G
EOF
```
