```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-calc.slice
[Unit]
Description=Slice calc
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
