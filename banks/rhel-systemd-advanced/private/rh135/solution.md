```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-bill.slice
[Unit]
Description=Slice bill
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
