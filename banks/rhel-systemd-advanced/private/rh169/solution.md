```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-grpc.slice
[Unit]
Description=Slice grpc
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
