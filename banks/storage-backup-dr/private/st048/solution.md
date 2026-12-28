```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/hook.conf
dataset=tank/hook
compression=lz4
atime=off
quota=50G
EOF
```
