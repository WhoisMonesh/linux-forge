```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/nova.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: nova
EOF
```
