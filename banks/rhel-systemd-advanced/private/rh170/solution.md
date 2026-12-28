```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-gw.slice
[Unit]
Description=Slice gw
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
