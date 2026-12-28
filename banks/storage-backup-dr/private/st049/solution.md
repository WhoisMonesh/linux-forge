```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/hr.conf
dataset=tank/hr
compression=lz4
atime=off
quota=50G
EOF
```
