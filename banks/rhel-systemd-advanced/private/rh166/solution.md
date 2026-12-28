```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-geo.slice
[Unit]
Description=Slice geo
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
