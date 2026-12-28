```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/falcon.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: falcon
EOF
```
