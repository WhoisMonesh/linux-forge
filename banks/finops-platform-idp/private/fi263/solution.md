```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/cache.yaml
sed -i 's|cost_center_unassigned|team: cache|g' /opt/idp/finops/cache.yaml
cat /opt/idp/finops/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cache.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
