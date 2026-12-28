```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-mesh.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="mesh", MODE="0660"
EOF
```
