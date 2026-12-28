```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-idx.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="idx", MODE="0660"
EOF
```
