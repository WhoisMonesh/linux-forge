```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cron.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="cron", MODE="0660"
EOF
```
