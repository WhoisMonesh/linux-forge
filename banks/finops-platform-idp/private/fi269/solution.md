```bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/ci.yaml
team: ci
monthly_budget_usd: 10500
alert_threshold_pct: 80
EOF
```
