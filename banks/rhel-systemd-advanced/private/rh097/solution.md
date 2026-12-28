```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-fed.path
[Unit]
Description=Watch fed
[Path]
PathChanged=/opt/watch/fed
[Install]
WantedBy=multi-user.target
EOF
```
