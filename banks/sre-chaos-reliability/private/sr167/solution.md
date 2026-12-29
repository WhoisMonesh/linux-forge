```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/git.yaml
sed -i 's|deprecated_slo_val|service: git|g' /opt/sre/budgets/git.yaml
cat /opt/sre/budgets/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/git.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
