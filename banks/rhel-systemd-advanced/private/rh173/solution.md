```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-hr.slice
[Unit]
Description=Slice hr
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
