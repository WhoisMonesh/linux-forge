```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cdn.slice
[Unit]
Description=Slice cdn
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
