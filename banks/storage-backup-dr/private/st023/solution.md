```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cms.conf
dataset=tank/cms
compression=lz4
atime=off
quota=50G
EOF
```
