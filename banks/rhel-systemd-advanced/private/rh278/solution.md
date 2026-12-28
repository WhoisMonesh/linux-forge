```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-docs.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="docs", MODE="0660"
EOF
```
