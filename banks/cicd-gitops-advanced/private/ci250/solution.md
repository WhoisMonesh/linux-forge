```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/atlas.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: atlas
EOF
```
