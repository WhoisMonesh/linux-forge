```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/auth.conf
dataset=tank/auth
compression=lz4
atime=off
quota=50G
EOF
```
