```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-file.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="file", MODE="0660"
EOF
```
