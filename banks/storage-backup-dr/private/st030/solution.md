```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/docs.conf
dataset=tank/docs
compression=lz4
atime=off
quota=50G
EOF
```
