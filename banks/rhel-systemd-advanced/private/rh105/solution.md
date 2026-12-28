```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-git.path
[Unit]
Description=Watch git
[Path]
PathChanged=/opt/watch/git
[Install]
WantedBy=multi-user.target
EOF
```
