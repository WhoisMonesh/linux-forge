```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-ing.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="ing", MODE="0660"
EOF
```
