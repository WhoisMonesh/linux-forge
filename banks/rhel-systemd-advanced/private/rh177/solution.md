```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-ing.slice
[Unit]
Description=Slice ing
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
