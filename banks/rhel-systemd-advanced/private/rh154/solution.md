```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-docs.slice
[Unit]
Description=Slice docs
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
