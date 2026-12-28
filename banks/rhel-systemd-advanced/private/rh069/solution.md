```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-auth.path
[Unit]
Description=Watch auth
[Path]
PathChanged=/opt/watch/auth
[Install]
WantedBy=multi-user.target
EOF
```
