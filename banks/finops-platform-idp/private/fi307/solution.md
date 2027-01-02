```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/mail.yaml
sed -i 's|cost_center_unassigned|team: mail|g' /opt/idp/finops/mail.yaml
cat /opt/idp/finops/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/mail.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
