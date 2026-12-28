```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/cedar.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: cedar
EOF
```
