```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-auth.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="auth", MODE="0660"
EOF
```
