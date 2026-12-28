```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-job.slice
[Unit]
Description=Slice job
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
