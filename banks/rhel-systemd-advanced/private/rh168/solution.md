```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-gql.slice
[Unit]
Description=Slice gql
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
