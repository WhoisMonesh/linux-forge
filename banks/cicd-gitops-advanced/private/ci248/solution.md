```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/omega.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: omega
EOF
```
