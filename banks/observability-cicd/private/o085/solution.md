```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/cdn-cache-hit.md
# SLO: cdn-cache-hit

- Target: **95%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
