```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/grpc.md
# Game Day: grpc

- Hypothesis: grpc survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
