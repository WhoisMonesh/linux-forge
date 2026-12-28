```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/job.conf
dataset=tank/job
compression=lz4
atime=off
quota=50G
EOF
```
