```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-batch.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="batch", MODE="0660"
EOF
```
