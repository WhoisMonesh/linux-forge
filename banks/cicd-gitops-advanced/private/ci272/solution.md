```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/granite.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: granite
EOF
```
