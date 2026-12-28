```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/auth-latency-p95.md
# SLO: auth-latency-p95

- Target: **150ms**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
