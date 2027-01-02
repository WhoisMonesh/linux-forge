```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/cert.yaml
sed -i 's|cost_center_unassigned|team: cert|g' /opt/idp/finops/cert.yaml
cat /opt/idp/finops/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cert.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
