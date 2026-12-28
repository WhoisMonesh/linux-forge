```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-batch.slice
[Unit]
Description=Slice batch
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
