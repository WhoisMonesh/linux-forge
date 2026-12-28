```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-flow.slice
[Unit]
Description=Slice flow
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
