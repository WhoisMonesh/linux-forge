```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/cms.yaml
sed -i 's|owner: team-unassigned|owner: team-cms|g' /opt/idp/backstage/cms.yaml
cat /opt/idp/backstage/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/cms.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
