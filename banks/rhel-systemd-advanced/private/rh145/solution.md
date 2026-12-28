```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-ci.slice
[Unit]
Description=Slice ci
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
