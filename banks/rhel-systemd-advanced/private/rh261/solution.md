```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-boot.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="boot", MODE="0660"
EOF
```
