```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/cipher.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: cipher
EOF
```
