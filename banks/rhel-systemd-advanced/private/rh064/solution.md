```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-adm.path
[Unit]
Description=Watch adm
[Path]
PathChanged=/opt/watch/adm
[Install]
WantedBy=multi-user.target
EOF
```
