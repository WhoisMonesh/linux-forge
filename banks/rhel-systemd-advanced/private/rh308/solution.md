```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-map.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="map", MODE="0660"
EOF
```
