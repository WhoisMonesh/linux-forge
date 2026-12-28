```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/fw.conf
ARRAY /dev/md/fw metadata=1.2 level=raid1 num-devices=2
EOF
```
