```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/alert.conf
ARRAY /dev/md/alert metadata=1.2 level=raid1 num-devices=2
EOF
```
