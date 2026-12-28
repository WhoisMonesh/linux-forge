```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/geo.yaml
sed -i 's|owner: team-unassigned|owner: team-geo|g' /opt/idp/backstage/geo.yaml
cat /opt/idp/backstage/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/geo.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
