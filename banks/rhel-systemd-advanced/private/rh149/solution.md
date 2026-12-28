```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-crm.slice
[Unit]
Description=Slice crm
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
