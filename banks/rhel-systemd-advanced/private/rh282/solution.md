```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-exp.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="exp", MODE="0660"
EOF
```
