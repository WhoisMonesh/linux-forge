```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-dns.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="dns", MODE="0660"
EOF
```
