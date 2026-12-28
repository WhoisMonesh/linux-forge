```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-hook.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="hook", MODE="0660"
EOF
```
