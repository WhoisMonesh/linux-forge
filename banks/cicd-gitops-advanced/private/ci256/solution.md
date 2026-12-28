```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/cloud.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: cloud
EOF
```
