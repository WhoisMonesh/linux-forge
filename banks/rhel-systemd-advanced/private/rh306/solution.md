```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-log.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="log", MODE="0660"
EOF
```
