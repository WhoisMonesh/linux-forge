```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-calc.path
[Unit]
Description=Watch calc
[Path]
PathChanged=/opt/watch/calc
[Install]
WantedBy=multi-user.target
EOF
```
