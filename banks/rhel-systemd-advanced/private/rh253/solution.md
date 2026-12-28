```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-app.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="app", MODE="0660"
EOF
```
