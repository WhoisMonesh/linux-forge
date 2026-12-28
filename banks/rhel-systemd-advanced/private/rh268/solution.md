```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-chat.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="chat", MODE="0660"
EOF
```
