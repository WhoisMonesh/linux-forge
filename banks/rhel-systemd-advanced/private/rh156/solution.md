```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-etl.slice
[Unit]
Description=Slice etl
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
