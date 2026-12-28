```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-10.conf
UUID=demo-00010 /mnt/store-10 xfs defaults,noatime 0 2
EOF
```
