```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/search-latency-p99.md
# SLO: search-latency-p99

- Target: **300ms**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
