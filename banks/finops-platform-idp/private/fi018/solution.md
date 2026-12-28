```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/cdn.yaml
sed -i 's|owner: team-unassigned|owner: team-cdn|g' /opt/idp/backstage/cdn.yaml
cat /opt/idp/backstage/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/cdn.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
