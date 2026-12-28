```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/horizon.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: horizon
EOF
```
