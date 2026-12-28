```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cdn.conf
dataset=tank/cdn
compression=lz4
atime=off
quota=50G
EOF
```
