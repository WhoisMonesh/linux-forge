```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/ci.conf
dataset=tank/ci
compression=lz4
atime=off
quota=50G
EOF
```
