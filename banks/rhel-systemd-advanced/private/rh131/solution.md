```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-auth.slice
[Unit]
Description=Slice auth
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
