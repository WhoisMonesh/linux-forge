```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-04.conf
UUID=demo-0004 /mnt/store-04 xfs defaults,noatime 0 2
EOF
```
