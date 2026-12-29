```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/mesh.yaml
sed -i 's|deprecated_slo_val|service: mesh|g' /opt/sre/budgets/mesh.yaml
cat /opt/sre/budgets/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/mesh.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
