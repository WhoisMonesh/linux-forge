```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/form.yaml
sed -i 's|owner: team-unassigned|owner: team-form|g' /opt/idp/backstage/form.yaml
cat /opt/idp/backstage/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/form.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
