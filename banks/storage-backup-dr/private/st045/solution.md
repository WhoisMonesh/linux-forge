```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/grpc.conf
dataset=tank/grpc
compression=lz4
atime=off
quota=50G
EOF
```
