```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/arch.conf
dataset=tank/arch
compression=lz4
atime=off
quota=50G
EOF
```
