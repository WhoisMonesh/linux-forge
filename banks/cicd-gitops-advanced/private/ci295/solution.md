```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/oasis.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: oasis
EOF
```
