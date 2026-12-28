```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-kiosk.slice
[Unit]
Description=Slice kiosk
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
