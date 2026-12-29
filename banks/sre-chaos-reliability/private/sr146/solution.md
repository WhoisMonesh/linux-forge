```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/cli.yaml
sed -i 's|deprecated_slo_val|service: cli|g' /opt/sre/budgets/cli.yaml
cat /opt/sre/budgets/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cli.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
