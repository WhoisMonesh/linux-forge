```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cart.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="cart", MODE="0660"
EOF
```
