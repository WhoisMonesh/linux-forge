```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/evt.yaml
sed -i 's|owner: team-unassigned|owner: team-evt|g' /opt/idp/backstage/evt.yaml
cat /opt/idp/backstage/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/evt.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
