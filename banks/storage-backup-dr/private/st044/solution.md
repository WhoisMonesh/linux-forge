```bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/gql.conf
dataset=tank/gql
compression=lz4
atime=off
quota=50G
EOF
```
