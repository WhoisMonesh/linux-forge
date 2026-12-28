```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-file.slice
[Unit]
Description=Slice file
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
