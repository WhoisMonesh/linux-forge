```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cdn.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="cdn", MODE="0660"
EOF
```
