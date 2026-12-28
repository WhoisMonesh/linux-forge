```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-git.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="git", MODE="0660"
EOF
```
