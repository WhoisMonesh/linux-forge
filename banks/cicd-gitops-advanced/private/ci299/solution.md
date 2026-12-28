```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/oxide.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: oxide
EOF
```
