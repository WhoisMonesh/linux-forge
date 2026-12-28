```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-kiosk.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="kiosk", MODE="0660"
EOF
```
