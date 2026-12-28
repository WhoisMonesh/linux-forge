```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/flare.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: flare
EOF
```
