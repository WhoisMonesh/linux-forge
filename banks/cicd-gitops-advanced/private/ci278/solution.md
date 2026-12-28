```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/jet.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: jet
EOF
```
