```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-fed.slice
[Unit]
Description=Slice fed
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
