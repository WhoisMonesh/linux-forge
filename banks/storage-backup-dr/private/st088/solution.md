```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cron.conf
ARRAY /dev/md/cron metadata=1.2 level=raid1 num-devices=2
EOF
```
