```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-job.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="job", MODE="0660"
EOF
```
