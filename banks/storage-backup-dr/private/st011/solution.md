```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/bill.conf
dataset=tank/bill
compression=lz4
atime=off
quota=50G
EOF
```
