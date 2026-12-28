```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-fw.slice
[Unit]
Description=Slice fw
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
