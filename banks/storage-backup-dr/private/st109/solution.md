```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/ha.conf
ARRAY /dev/md/ha metadata=1.2 level=raid1 num-devices=2
EOF
```
