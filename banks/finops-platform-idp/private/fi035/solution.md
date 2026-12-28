```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/fed.yaml
sed -i 's|owner: team-unassigned|owner: team-fed|g' /opt/idp/backstage/fed.yaml
cat /opt/idp/backstage/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/fed.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
