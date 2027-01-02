```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/auto.yaml
sed -i 's|cost_center_unassigned|name: auto-scale|g' /opt/idp/keda/auto.yaml
cat /opt/idp/keda/auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/auto.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
