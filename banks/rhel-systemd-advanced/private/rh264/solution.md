```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-calc.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="calc", MODE="0660"
EOF
```
