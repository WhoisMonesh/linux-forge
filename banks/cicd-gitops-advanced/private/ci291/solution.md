```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/nexus.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: nexus
EOF
```
