```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/app.yaml
sed -i 's|owner: team-unassigned|owner: team-app|g' /opt/idp/backstage/app.yaml
cat /opt/idp/backstage/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/app.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
