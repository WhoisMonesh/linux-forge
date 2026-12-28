```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/onyx.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: onyx
EOF
```
