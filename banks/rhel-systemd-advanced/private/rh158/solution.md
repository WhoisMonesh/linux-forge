```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-exp.slice
[Unit]
Description=Slice exp
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
