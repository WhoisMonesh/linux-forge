```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cert.slice
[Unit]
Description=Slice cert
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
