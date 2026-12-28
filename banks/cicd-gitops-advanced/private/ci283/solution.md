```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/legacy.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: legacy
EOF
```
