```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-bus.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="bus", MODE="0660"
EOF
```
