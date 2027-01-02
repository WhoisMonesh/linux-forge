```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/cache.yaml
sed -i 's|cost_center_unassigned|name: cache-scale|g' /opt/idp/keda/cache.yaml
cat /opt/idp/keda/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cache.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
