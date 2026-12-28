```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-data.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="data", MODE="0660"
EOF
```
