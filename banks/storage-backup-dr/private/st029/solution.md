```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/dns.conf
dataset=tank/dns
compression=lz4
atime=off
quota=50G
EOF
```
