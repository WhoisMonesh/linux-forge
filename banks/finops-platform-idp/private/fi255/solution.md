```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/auth.yaml
sed -i 's|cost_center_unassigned|team: auth|g' /opt/idp/finops/auth.yaml
cat /opt/idp/finops/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/auth.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
