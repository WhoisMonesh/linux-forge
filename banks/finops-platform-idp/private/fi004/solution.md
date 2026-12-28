```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/api.yaml
sed -i 's|owner: team-unassigned|owner: team-api|g' /opt/idp/backstage/api.yaml
cat /opt/idp/backstage/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/api.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
