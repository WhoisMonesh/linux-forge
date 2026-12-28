```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/pdf-render-slo.md
# SLO: pdf-render-slo

- Target: **99.0%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
