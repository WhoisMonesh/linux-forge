```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/docs.yaml
sed -i 's|owner: team-unassigned|owner: team-docs|g' /opt/idp/backstage/docs.yaml
cat /opt/idp/backstage/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/docs.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
