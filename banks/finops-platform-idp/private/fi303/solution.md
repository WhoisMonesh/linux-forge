```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/job.yaml
sed -i 's|cost_center_unassigned|team: job|g' /opt/idp/finops/job.yaml
cat /opt/idp/finops/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/job.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
