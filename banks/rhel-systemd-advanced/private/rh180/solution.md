```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-key.slice
[Unit]
Description=Slice key
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
