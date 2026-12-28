```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/gw.conf
ARRAY /dev/md/gw metadata=1.2 level=raid1 num-devices=2
EOF
```
