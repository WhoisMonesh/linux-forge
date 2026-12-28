```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/apex.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: apex
EOF
```
