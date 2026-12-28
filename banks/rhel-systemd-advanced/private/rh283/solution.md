```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-fed.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="fed", MODE="0660"
EOF
```
