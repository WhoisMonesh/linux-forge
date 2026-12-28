```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cron.slice
[Unit]
Description=Slice cron
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
