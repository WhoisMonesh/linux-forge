```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-hook.path
[Unit]
Description=Watch hook
[Path]
PathChanged=/opt/watch/hook
[Install]
WantedBy=multi-user.target
EOF
```
