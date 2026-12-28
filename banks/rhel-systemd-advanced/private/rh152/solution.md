```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-db.slice
[Unit]
Description=Slice db
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
