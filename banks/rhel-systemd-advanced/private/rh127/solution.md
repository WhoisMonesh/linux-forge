```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-alert.slice
[Unit]
Description=Slice alert
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
