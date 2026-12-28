```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-07.conf
UUID=demo-0007 /mnt/store-07 ext4 defaults,noatime 0 2
EOF
```
