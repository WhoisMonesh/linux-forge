```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-meta.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="meta", MODE="0660"
EOF
```
