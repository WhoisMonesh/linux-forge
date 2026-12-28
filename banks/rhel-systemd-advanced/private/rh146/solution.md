```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cli.slice
[Unit]
Description=Slice cli
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
