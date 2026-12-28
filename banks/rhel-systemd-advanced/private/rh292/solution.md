```bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-gql.rules
ACTION=="add", SUBSYSTEM=="block", ENV{ID_SERIAL}=="gql", MODE="0660"
EOF
```
