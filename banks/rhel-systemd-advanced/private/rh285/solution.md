```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-fin.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="fin", MODE="0660"
EOF
```
