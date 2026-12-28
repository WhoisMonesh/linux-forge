```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-alert.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="alert", MODE="0660"
EOF
```
