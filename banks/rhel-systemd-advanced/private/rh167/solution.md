```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-git.slice
[Unit]
Description=Slice git
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
