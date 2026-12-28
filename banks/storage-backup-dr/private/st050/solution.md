```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/iam.conf
dataset=tank/iam
compression=lz4
atime=off
quota=50G
EOF
```
