```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-acct.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="acct", MODE="0660"
EOF
```
