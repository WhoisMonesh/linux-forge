```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-crm.path
[Unit]
Description=Watch crm
[Path]
PathChanged=/opt/watch/crm
[Install]
WantedBy=multi-user.target
EOF
```
