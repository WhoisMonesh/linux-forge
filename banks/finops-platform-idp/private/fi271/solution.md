```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/cms.yaml
sed -i 's|cost_center_unassigned|team: cms|g' /opt/idp/finops/cms.yaml
cat /opt/idp/finops/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cms.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
