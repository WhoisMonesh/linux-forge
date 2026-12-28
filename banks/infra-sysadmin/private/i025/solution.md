```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-05.conf
UUID=demo-0005 /mnt/store-05 ext4 defaults,noatime 0 2
EOF
```
