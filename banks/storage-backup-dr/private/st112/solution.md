```bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/iam.conf
ARRAY /dev/md/iam metadata=1.2 level=raid1 num-devices=2
EOF
```
