```bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/edge.yaml
service: edge
availability_target: 99.95
burn_rate_alert: 14.4
EOF
```
