```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-blob.slice
[Unit]
Description=Slice blob
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
