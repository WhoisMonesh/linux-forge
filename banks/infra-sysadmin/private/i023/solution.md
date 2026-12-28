```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-03.conf
UUID=demo-0003 /mnt/store-03 ext4 defaults,noatime 0 2
EOF
```
