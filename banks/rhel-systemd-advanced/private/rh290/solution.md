```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-geo.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="geo", MODE="0660"
EOF
```
