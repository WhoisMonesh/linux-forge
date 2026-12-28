```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/carbon.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: carbon
EOF
```
