```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-edge.slice
[Unit]
Description=Slice edge
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
