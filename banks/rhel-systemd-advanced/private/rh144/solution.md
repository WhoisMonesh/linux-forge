```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-chat.slice
[Unit]
Description=Slice chat
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
