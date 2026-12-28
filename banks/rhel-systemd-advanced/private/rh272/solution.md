```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-core.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="core", MODE="0660"
EOF
```
