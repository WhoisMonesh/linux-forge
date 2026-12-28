```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cert.conf
dataset=tank/cert
compression=lz4
atime=off
quota=50G
EOF
```
