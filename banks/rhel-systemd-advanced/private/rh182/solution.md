```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-log.slice
[Unit]
Description=Slice log
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
