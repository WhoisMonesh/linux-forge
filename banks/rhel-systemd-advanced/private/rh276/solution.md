```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-db.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="db", MODE="0660"
EOF
```
