```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-data.slice
[Unit]
Description=Slice data
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
