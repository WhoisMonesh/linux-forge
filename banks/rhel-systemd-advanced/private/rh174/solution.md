```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-iam.slice
[Unit]
Description=Slice iam
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
