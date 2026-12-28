```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-idx.slice
[Unit]
Description=Slice idx
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
