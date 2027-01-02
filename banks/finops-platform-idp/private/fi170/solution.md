```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/gw.yaml
sed -i 's|cost_center_unassigned|name: gw-scale|g' /opt/idp/keda/gw.yaml
cat /opt/idp/keda/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/gw.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
