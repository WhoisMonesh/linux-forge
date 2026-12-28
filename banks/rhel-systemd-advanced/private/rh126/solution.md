```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-adm.slice
[Unit]
Description=Slice adm
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
