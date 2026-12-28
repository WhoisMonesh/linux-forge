```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-key.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="key", MODE="0660"
EOF
```
