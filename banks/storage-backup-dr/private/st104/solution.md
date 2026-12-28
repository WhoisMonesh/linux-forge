```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/geo.conf
ARRAY /dev/md/geo metadata=1.2 level=raid1 num-devices=2
EOF
```
