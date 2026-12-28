```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-arch.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="arch", MODE="0660"
EOF
```
