```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-flag.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="flag", MODE="0660"
EOF
```
