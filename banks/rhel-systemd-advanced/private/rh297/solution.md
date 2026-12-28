```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-hr.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="hr", MODE="0660"
EOF
```
