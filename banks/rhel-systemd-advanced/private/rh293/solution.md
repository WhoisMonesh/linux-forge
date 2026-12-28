```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-grpc.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="grpc", MODE="0660"
EOF
```
