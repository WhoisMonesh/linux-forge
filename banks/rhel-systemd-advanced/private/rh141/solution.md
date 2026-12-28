```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cart.slice
[Unit]
Description=Slice cart
[Slice]
CPUQuota=50%
MemoryMax=1G
EOF
```
