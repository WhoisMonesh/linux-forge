```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-dns.slice
[Unit]
Description=Slice dns
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
