```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-geo.path
[Unit]
Description=Watch geo
[Path]
PathChanged=/opt/watch/geo
[Install]
WantedBy=multi-user.target
EOF
```
