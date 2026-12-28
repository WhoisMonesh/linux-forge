```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-flag.slice
[Unit]
Description=Slice flag
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
