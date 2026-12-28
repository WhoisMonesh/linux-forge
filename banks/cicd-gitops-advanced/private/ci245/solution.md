```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/epsilon.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: epsilon
EOF
```
