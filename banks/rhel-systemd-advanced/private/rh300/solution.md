```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-img.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="img", MODE="0660"
EOF
```
