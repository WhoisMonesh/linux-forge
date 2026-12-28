```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-edge.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="edge", MODE="0660"
EOF
```
