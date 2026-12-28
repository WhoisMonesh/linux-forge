```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-form.slice
[Unit]
Description=Slice form
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
