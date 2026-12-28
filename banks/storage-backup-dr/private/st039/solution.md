```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/flow.conf
dataset=tank/flow
compression=lz4
atime=off
quota=50G
EOF
```
