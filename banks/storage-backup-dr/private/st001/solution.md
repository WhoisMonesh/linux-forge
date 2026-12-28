```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/acct.conf
dataset=tank/acct
compression=lz4
atime=off
quota=50G
EOF
```
