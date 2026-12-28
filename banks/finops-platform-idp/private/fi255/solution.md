```bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/auth.yaml
team: auth
monthly_budget_usd: 3500
alert_threshold_pct: 80
EOF
```
