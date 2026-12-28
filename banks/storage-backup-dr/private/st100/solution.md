```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/flag.conf
ARRAY /dev/md/flag metadata=1.2 level=raid1 num-devices=2
EOF
```
