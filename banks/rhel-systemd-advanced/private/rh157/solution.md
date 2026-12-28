```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-evt.slice
[Unit]
Description=Slice evt
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
