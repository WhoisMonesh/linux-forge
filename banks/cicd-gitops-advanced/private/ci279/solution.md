```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/kernel.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: kernel
EOF
```
