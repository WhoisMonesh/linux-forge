```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-mail.slice
[Unit]
Description=Slice mail
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
