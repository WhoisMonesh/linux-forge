```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/helix.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: helix
EOF
```
