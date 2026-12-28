```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-ci.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="ci", MODE="0660"
EOF
```
