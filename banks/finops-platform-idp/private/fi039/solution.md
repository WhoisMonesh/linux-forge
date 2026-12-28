```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/flow.yaml
sed -i 's|owner: team-unassigned|owner: team-flow|g' /opt/idp/backstage/flow.yaml
cat /opt/idp/backstage/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/flow.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
