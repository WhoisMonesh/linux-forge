```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/lattice.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: lattice
EOF
```
