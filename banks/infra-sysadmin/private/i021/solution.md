```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-01.conf
UUID=demo-0001 /mnt/store-01 ext4 defaults,noatime 0 2
EOF
```
