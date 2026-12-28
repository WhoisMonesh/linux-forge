```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/iron.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: iron
EOF
```
