```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-mail.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="mail", MODE="0660"
EOF
```
