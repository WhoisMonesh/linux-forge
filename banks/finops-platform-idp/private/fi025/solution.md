```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/crm.yaml
sed -i 's|owner: team-unassigned|owner: team-crm|g' /opt/idp/backstage/crm.yaml
cat /opt/idp/backstage/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/crm.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
