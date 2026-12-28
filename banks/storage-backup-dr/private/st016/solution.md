```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/calc.conf
dataset=tank/calc
compression=lz4
atime=off
quota=50G
EOF
```
