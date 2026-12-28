```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-job.path
[Unit]
Description=Watch job
[Path]
PathChanged=/opt/watch/job
[Install]
WantedBy=multi-user.target
EOF
```
