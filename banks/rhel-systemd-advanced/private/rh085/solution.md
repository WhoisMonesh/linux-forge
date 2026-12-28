```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cms.path
[Unit]
Description=Watch cms
[Path]
PathChanged=/opt/watch/cms
[Install]
WantedBy=multi-user.target
EOF
```
