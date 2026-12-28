```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/mercury.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: mercury
EOF
```
