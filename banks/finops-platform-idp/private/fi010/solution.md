```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/batch.yaml
sed -i 's|owner: team-unassigned|owner: team-batch|g' /opt/idp/backstage/batch.yaml
cat /opt/idp/backstage/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/batch.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
