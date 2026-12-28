```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-arch.slice
[Unit]
Description=Slice arch
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
