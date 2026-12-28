```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-app.slice
[Unit]
Description=Slice app
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
