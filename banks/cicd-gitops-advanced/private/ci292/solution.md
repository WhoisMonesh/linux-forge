```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/nimbus.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: nimbus
EOF
```
