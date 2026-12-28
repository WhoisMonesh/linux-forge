```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-bill.path
[Unit]
Description=Watch bill
[Path]
PathChanged=/opt/watch/bill
[Install]
WantedBy=multi-user.target
EOF
```
