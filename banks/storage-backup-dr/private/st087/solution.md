```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/crm.conf
ARRAY /dev/md/crm metadata=1.2 level=raid1 num-devices=2
EOF
```
