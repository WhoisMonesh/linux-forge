```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cli.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="cli", MODE="0660"
EOF
```
