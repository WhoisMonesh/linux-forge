```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-bak.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="bak", MODE="0660"
EOF
```
