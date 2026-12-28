```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-blob.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="blob", MODE="0660"
EOF
```
