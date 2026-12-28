```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/bak.conf
ARRAY /dev/md/bak metadata=1.2 level=raid1 num-devices=2
EOF
```
