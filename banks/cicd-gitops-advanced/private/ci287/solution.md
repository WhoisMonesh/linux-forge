```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/meadow.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: meadow
EOF
```
