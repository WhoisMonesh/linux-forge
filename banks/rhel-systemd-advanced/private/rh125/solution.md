```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-acct.slice
[Unit]
Description=Slice acct
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
