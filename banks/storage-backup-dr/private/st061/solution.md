```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/mesh.conf
dataset=tank/mesh
compression=lz4
atime=off
quota=50G
EOF
```
