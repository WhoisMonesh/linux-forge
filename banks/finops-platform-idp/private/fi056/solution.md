```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/key.yaml
sed -i 's|owner: team-unassigned|owner: team-key|g' /opt/idp/backstage/key.yaml
cat /opt/idp/backstage/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/key.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
