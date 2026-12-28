```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/job.yaml
- rule: Detect job Shell
  desc: Unexpected shell in job
  priority: WARNING
EOF
```
