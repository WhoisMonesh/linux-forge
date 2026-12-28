```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-adm.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="adm", MODE="0660"
EOF
```
