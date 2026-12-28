```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/mesh.yaml
- rule: Detect mesh Shell
  desc: Unexpected shell in mesh
  priority: WARNING
EOF
```
