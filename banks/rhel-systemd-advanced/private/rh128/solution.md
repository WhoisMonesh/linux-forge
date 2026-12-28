```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-api.slice
[Unit]
Description=Slice api
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
