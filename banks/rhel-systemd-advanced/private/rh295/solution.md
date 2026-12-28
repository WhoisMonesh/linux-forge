```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-ha.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="ha", MODE="0660"
EOF
```
