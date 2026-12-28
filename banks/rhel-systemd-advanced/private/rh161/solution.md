```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-fin.slice
[Unit]
Description=Slice fin
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
