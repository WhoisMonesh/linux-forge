```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/cli.yaml
sed -i 's|cost_center_unassigned|team: cli|g' /opt/idp/finops/cli.yaml
cat /opt/idp/finops/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cli.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
