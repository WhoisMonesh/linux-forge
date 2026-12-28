```bash
mkdir -p /etc/systemd/journald.conf.d
cat <<'EOF' > /etc/systemd/journald.conf.d/size.conf
SystemMaxUse=500M
EOF
```
