```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/harbor.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: harbor
EOF
```
