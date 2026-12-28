```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cache.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="cache", MODE="0660"
EOF
```
