```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/chat.conf
dataset=tank/chat
compression=lz4
atime=off
quota=50G
EOF
```
