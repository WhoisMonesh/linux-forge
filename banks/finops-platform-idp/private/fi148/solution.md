```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/core.yaml
sed -i 's|cost_center_unassigned|name: core-scale|g' /opt/idp/keda/core.yaml
cat /opt/idp/keda/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/core.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
