```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/app.conf
ARRAY /dev/md/app metadata=1.2 level=raid1 num-devices=2
EOF
```
