```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-09.conf
UUID=demo-0009 /mnt/store-09 ext4 defaults,noatime 0 2
EOF
```
