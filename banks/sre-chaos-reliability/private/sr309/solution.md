```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/mesh.md
# Game Day: mesh

- Hypothesis: mesh survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
