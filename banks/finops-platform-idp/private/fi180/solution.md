```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/key.yaml
sed -i 's|cost_center_unassigned|name: key-scale|g' /opt/idp/keda/key.yaml
cat /opt/idp/keda/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/key.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
