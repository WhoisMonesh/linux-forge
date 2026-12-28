```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-inv.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="inv", MODE="0660"
EOF
```
