```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/boot.conf
ARRAY /dev/md/boot metadata=1.2 level=raid1 num-devices=2
EOF
```
