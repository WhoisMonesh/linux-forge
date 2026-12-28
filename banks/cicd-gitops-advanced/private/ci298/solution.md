```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/origin.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: origin
EOF
```
