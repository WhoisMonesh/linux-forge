```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cache.slice
[Unit]
Description=Slice cache
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
