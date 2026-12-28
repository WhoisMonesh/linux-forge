```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/bus.yaml
sed -i 's|owner: team-unassigned|owner: team-bus|g' /opt/idp/backstage/bus.yaml
cat /opt/idp/backstage/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/bus.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
