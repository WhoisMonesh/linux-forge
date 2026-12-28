```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-bus.slice
[Unit]
Description=Slice bus
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
