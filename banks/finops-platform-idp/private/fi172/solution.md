```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/hook.yaml
sed -i 's|cost_center_unassigned|name: hook-scale|g' /opt/idp/keda/hook.yaml
cat /opt/idp/keda/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/hook.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
