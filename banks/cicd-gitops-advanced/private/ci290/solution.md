```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/meteor.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: meteor
EOF
```
