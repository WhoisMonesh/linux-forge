```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cms.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="cms", MODE="0660"
EOF
```
