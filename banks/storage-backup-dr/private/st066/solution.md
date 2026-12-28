```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/api.conf
ARRAY /dev/md/api metadata=1.2 level=raid1 num-devices=2
EOF
```
