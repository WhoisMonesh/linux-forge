```bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/cron.yaml
team: cron
monthly_budget_usd: 13000
alert_threshold_pct: 80
EOF
```
