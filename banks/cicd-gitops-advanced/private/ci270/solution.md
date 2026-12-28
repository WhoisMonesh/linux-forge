```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/fusion.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: fusion
EOF
```
