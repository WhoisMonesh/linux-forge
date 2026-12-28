```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-inv.slice
[Unit]
Description=Slice inv
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
