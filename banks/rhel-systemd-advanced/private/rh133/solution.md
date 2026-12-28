```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-bak.slice
[Unit]
Description=Slice bak
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
