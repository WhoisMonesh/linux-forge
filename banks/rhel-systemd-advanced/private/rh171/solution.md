```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-ha.slice
[Unit]
Description=Slice ha
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
