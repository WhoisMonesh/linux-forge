```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/mail.conf
dataset=tank/mail
compression=lz4
atime=off
quota=50G
EOF
```
