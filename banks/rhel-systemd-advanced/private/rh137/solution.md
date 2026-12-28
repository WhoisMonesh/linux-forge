```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-boot.slice
[Unit]
Description=Slice boot
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
