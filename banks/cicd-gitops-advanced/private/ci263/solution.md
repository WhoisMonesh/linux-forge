```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/edge.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: edge
EOF
```
