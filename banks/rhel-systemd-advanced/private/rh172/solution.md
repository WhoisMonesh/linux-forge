```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-hook.slice
[Unit]
Description=Slice hook
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
