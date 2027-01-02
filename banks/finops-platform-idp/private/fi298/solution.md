```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/iam.yaml
sed -i 's|cost_center_unassigned|team: iam|g' /opt/idp/finops/iam.yaml
cat /opt/idp/finops/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/iam.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
