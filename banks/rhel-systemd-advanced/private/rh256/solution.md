```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-auto.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="auto", MODE="0660"
EOF
```
