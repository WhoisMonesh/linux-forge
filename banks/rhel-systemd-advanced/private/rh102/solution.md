```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-form.path
[Unit]
Description=Watch form
[Path]
PathChanged=/opt/watch/form
[Install]
WantedBy=multi-user.target
EOF
```
