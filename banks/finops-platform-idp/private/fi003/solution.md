```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/alert.yaml
sed -i 's|owner: team-unassigned|owner: team-alert|g' /opt/idp/backstage/alert.yaml
cat /opt/idp/backstage/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/alert.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
