```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/bak.yaml
sed -i 's|owner: team-unassigned|owner: team-bak|g' /opt/idp/backstage/bak.yaml
cat /opt/idp/backstage/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/bak.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
