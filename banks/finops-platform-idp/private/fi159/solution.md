```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/fed.yaml
sed -i 's|cost_center_unassigned|name: fed-scale|g' /opt/idp/keda/fed.yaml
cat /opt/idp/keda/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/fed.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
