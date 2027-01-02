```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/app.yaml
sed -i 's|cost_center_unassigned|name: app-scale|g' /opt/idp/keda/app.yaml
cat /opt/idp/keda/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/app.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
