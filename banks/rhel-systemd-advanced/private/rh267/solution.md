```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cert.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="cert", MODE="0660"
EOF
```
