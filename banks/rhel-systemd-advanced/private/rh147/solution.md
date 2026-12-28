```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cms.slice
[Unit]
Description=Slice cms
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
