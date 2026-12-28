```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/kite.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: kite
EOF
```
