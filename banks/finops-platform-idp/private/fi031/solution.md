```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/edge.yaml
sed -i 's|owner: team-unassigned|owner: team-edge|g' /opt/idp/backstage/edge.yaml
cat /opt/idp/backstage/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/edge.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
