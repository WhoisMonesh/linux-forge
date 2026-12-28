```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-06.conf
UUID=demo-0006 /mnt/store-06 xfs defaults,noatime 0 2
EOF
```
