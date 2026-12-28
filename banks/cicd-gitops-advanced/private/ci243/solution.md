```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/gamma.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: gamma
EOF
```
