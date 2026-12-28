```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/grpc.yaml
- rule: Detect grpc Shell
  desc: Unexpected shell in grpc
  priority: WARNING
EOF
```
