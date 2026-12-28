```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/hr.yaml
sed -i 's|owner: team-unassigned|owner: team-hr|g' /opt/idp/backstage/hr.yaml
cat /opt/idp/backstage/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/hr.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
