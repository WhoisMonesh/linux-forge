```bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-02.conf
UUID=demo-0002 /mnt/store-02 xfs defaults,noatime 0 2
EOF
```
