```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/file.yaml
sed -i 's|owner: team-unassigned|owner: team-file|g' /opt/idp/backstage/file.yaml
cat /opt/idp/backstage/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/file.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
