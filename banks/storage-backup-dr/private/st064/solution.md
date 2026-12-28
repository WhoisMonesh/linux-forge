```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/adm.conf
ARRAY /dev/md/adm metadata=1.2 level=raid1 num-devices=2
EOF
```
