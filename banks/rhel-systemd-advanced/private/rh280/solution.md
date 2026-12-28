```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-etl.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="etl", MODE="0660"
EOF
```
