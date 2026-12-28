```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-map.slice
[Unit]
Description=Slice map
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
