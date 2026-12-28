```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-iam.path
[Unit]
Description=Watch iam
[Path]
PathChanged=/opt/watch/iam
[Install]
WantedBy=multi-user.target
EOF
```
