```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/frost.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: frost
EOF
```
