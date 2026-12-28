```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/peak.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: peak
EOF
```
