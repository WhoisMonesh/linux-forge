```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/comet.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: comet
EOF
```
