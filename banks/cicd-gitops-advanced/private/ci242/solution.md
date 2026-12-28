```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/beta.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: beta
EOF
```
