```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/core.yaml
sed -i 's|owner: team-unassigned|owner: team-core|g' /opt/idp/backstage/core.yaml
cat /opt/idp/backstage/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/core.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
