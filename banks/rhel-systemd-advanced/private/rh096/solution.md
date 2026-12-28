```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-exp.path
[Unit]
Description=Watch exp
[Path]
PathChanged=/opt/watch/exp
[Install]
WantedBy=multi-user.target
EOF
```
