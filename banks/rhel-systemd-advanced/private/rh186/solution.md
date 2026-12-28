```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-meta.slice
[Unit]
Description=Slice meta
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
