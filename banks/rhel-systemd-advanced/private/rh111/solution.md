```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-hr.path
[Unit]
Description=Watch hr
[Path]
PathChanged=/opt/watch/hr
[Install]
WantedBy=multi-user.target
EOF
```
