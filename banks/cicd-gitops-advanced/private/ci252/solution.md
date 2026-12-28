```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/bridge.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: bridge
EOF
```
