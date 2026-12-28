```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cli.conf
dataset=tank/cli
compression=lz4
atime=off
quota=50G
EOF
```
