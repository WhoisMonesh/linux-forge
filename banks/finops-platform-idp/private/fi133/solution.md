```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/bak.yaml
sed -i 's|cost_center_unassigned|name: bak-scale|g' /opt/idp/keda/bak.yaml
cat /opt/idp/keda/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/bak.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
