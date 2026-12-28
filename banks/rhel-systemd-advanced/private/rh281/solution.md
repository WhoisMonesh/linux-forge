```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-evt.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="evt", MODE="0660"
EOF
```
