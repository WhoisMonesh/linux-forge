```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-08.conf
UUID=demo-0008 /mnt/store-08 xfs defaults,noatime 0 2
EOF
```
