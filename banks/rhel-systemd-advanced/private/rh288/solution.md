```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-form.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="form", MODE="0660"
EOF
```
