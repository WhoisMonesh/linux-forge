```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/calc.yaml
sed -i 's|cost_center_unassigned|name: calc-scale|g' /opt/idp/keda/calc.yaml
cat /opt/idp/keda/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/calc.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
