```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/ha.yaml
sed -i 's|owner: team-unassigned|owner: team-ha|g' /opt/idp/backstage/ha.yaml
cat /opt/idp/backstage/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/ha.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
