```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-flow.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="flow", MODE="0660"
EOF
```
