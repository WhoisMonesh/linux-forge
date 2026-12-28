```bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/fiber.yaml
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# scan target: fiber
EOF
```
